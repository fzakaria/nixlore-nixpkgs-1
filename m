From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] angie: init at 1.4.0
Date: Sun, 17 Dec 2023 23:07:41 +0000
Message-ID: <268806.c1859316349@nixpkgs.nixlore.dev>
In-Reply-To: <268806@nixpkgs.nixlore.dev>
References: <268806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268806#issuecomment-1859316349
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 268806` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  20 packages built:

- angie
- angie-console-light
- angie-console-light.doc
- angie.doc
- angieQuic
- angieQuic.doc
- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- nginx
- nginx.doc
- nginxMainline
- nginxMainline.doc
- nginxQuic
- nginxQuic.doc
- nginxShibboleth
- nginxShibboleth.doc
- openresty
- openresty.doc

I also ran the tests:
```
/nix/store/6hgr341lax655n183r7m64mp5x5l9am9-vm-test-run-acme
/nix/store/fminlc0nr82gyi4wqbjxw9ib136aqs0c-vm-test-run-nginx-variant-angie
/nix/store/64p0pnmdcz9qczgnw2ghjvr62b5jc9yw-vm-test-run-angie-api
/nix/store/75a0y1kzykm6v0hkdp19qgmpqmafsvyv-vm-test-run-nginx-http3-angieQuic
/nix/store/8vcxximzd6xnmfd17024v90d4vk6pza7-vm-test-run-nginx
/nix/store/v73r3cddy25sax1n0gpnll3n507zr1rk-vm-test-run-nginx-auth
/nix/store/mnm22rs3lsmrhcaghl306l9k91g0f41a-vm-test-run-nginx-etag
/nix/store/zh1dbfcf358qr5pfxyzi6kp4cjwjiw30-vm-test-run-nginx-globalredirect
/nix/store/4vmcaf53dqhz5j36m4sivcr07hvin32p-vm-test-run-nginx-proxyprotocol
/nix/store/6xiz51mbl84d7wjzw7ds9s5qvzp63rsq-vm-test-run-nginx-pubhtml
/nix/store/95dbbcm5vqlzbxdibld6pvn7z3hakw5m-vm-test-run-nginx-sso
/nix/store/wrdl82vnggzdlzbmnlfxmwyshwg3rv48-vm-test-run-nginx-status-page
/nix/store/lsd4pxkkp72bn45k91hsbhh11mij0np2-vm-test-run-nginx-unix-socket
/nix/store/kd6dhnxay4w665srbwwmj75gqiqs7wg8-vm-test-run-nginx-variant-angieQuic
/nix/store/8lkisx1rmws77dhxykdi13c2phssa09d-vm-test-run-nginx-variant-nginx
/nix/store/p0r4pfc6w0ywyjxrwqvj4mw8lqwhxjk6-vm-test-run-nginx-variant-nginxQuic
/nix/store/hc9597mwfmnz3zyvd8vj6inmx9na442i-vm-test-run-nginx-variant-openresty
/nix/store/p649fvjz1i1lg0gsbn75cg7r1jgzbyhx-vm-test-run-nginx-variant-tengine
```
LGTM, waiting for ofborg

EDIT: seems like the aarch64-linux nginx-etag failure [is expected](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.nginx-etag.aarch64-linux)
