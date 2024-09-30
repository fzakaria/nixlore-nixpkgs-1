From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsm-client: 8.1.23.0 -> 8.1.24.0
Date: Mon, 30 Sep 2024 23:45:03 +0000
Message-ID: <345039.c2384475650@nixpkgs.nixlore.dev>
In-Reply-To: <345039@nixpkgs.nixlore.dev>
References: <345039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345039#issuecomment-2384475650
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`env -i ldd` gives me
```
results/tsm-client/dsm_dir/plugins/netappmgm/libssl.so.3: /nix/store/a54g4lwm3wgzz0y9k9f6cd37ijhdnybq-tsm-client-8.1.24.0-unwrapped/opt/tivoli/tsm/client/api/bin64/libcrypto.so.3: version `OPENSSL_3.3.0' not found (required by results/tsm-client/dsm_dir/plugins/netappmgm/libssl.so.3)
results/tsm-client/dsm_dir/plugins/netappmgm/libcurl.so: /nix/store/a54g4lwm3wgzz0y9k9f6cd37ijhdnybq-tsm-client-8.1.24.0-unwrapped/opt/tivoli/tsm/client/api/bin64/libssl.so.3: version `OPENSSL_3.2.0' not found (required by results/tsm-client/dsm_dir/plugins/netappmgm/libcurl.so)
results/tsm-client/opt/tivoli/tsm/client/ba/bin/plugins/netappmgm/libcurl.so: /nix/store/a54g4lwm3wgzz0y9k9f6cd37ijhdnybq-tsm-client-8.1.24.0-unwrapped/opt/tivoli/tsm/client/api/bin64/libssl.so.3: version `OPENSSL_3.2.0' not found (required by results/tsm-client/opt/tivoli/tsm/client/ba/bin/plugins/netappmgm/libcurl.so)
results/tsm-client/opt/tivoli/tsm/client/ba/bin/plugins/netappmgm/libssl.so.3: /nix/store/a54g4lwm3wgzz0y9k9f6cd37ijhdnybq-tsm-client-8.1.24.0-unwrapped/opt/tivoli/tsm/client/api/bin64/libcrypto.so.3: version `OPENSSL_3.3.0' not found (required by results/tsm-client/opt/tivoli/tsm/client/ba/bin/plugins/netappmgm/libssl.so.3)
```

Is this expected?
