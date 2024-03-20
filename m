From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocenaudio fails to build on NixOS 23.11
Date: Wed, 20 Mar 2024 18:01:26 +0000
Message-ID: <297504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297504
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ocenaudio` fails to build on `NixOS 23.11`

```
error: hash mismatch in fixed-output derivation '/nix/store/zsb3s3qqs1rrr2bzwzvcics6gj5k2llh-ocenaudio_debian9_64.deb?version=3.13.4.drv':
         specified: sha256-vE+xwwkBXIksy+6oygLDsrT8mFfHYIGcb6+8KMZe0no=
            got:    sha256-9eDDllf6D2hAhjztPhi1MrUky7zQfiE4uLAbfRDx+7s=
error: 1 dependencies of derivation '/nix/store/kv6pqb662kvbbf38cfjpzggwxis849s3-ocenaudio-3.13.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9xk1w5wf6ll80incr13q5hc0i0sbjpdn-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aly864jnq0j5w3kp2qxafgzxxslz7rq8-nixos-system-i7-4770T-23.11.5474.fa9f817df522.drv' failed to build
```

![image](https://github.com/NixOS/nixpkgs/assets/4227548/5c2715f4-2496-4ba3-a3eb-477fbc711f09)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297504
