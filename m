From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icloudpd: init at 1.17.3
Date: Sat, 13 Jan 2024 02:58:32 +0000
Message-ID: <280643.c1890271082@nixpkgs.nixlore.dev>
In-Reply-To: <280643@nixpkgs.nixlore.dev>
References: <280643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280643#issuecomment-1890271082
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also fails to build 
```
mport-from-derivation --option build-use-sandbox relaxed -f /home/kirillvr/.cache/nixpkgs-review/pr-280643/build.nix
error: builder for '/nix/store/va9xv1m8ljhsh6m2wn9l5h81nn0l2n5b-python3.11-icloudpd-1.17.3.drv' failed with exit code 1;
       last 10 log lines:
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for icloudpd-1.17.3-py3-none-any.whl
       >   - click==8.1.6 not satisfied by version 8.1.7
       >   - tqdm==4.66.0 not satisfied by version 4.66.1
       >   - urllib3==1.26.16 not satisfied by version 2.1.0
       >   - tzlocal==4.3.1 not satisfied by version 5.2
       >   - pytz==2022.7.1 not satisfied by version 2023.3.post1
       >   - certifi==2022.12.7 not satisfied by version 2023.11.17
       >   - keyring==23.13.1 not satisfied by version 24.3.0
       >   - keyrings-alt==4.2.0 not satisfied by version 5.0.0
       For full logs, run 'nix log /nix/store/va9xv1m8ljhsh6m2wn9l5h81nn0l2n5b-python3.11-icloudpd-1.17.3.drv'.
error: 1 dependencies of derivation '/nix/store/08blawpps880zc4iszy4ipyf81hlp909-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/280643

2 packages failed to build:
icloudpd icloudpd.dist
```
