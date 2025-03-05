From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdal: build failed
Date: Wed, 05 Mar 2025 06:19:01 +0000
Message-ID: <377570.c2699983234@nixpkgs.nixlore.dev>
In-Reply-To: <377570@nixpkgs.nixlore.dev>
References: <377570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377570#issuecomment-2699983234
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's working now.

```sh
> hydra-check gdal                                                                            
Build Status for gdal.aarch64-darwin on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/gdal.aarch64-darwin
✔              gdal-3.10.2  2025-02-20  https://hydra.nixos.org/build/290744100
⏹ (Cancelled)  gdal-3.10.2  2025-02-20  https://hydra.nixos.org/build/290367797
✔              gdal-3.10.2  2025-02-18  https://hydra.nixos.org/build/290109635
✔              gdal-3.10.1  2025-02-07  https://hydra.nixos.org/build/287991532
✔              gdal-3.10.1  2025-02-06  https://hydra.nixos.org/build/287685911
✖ (Failed)     gdal-3.10.1  2025-02-04  https://hydra.nixos.org/build/287584474
✔              gdal-3.10.1  2025-02-03  https://hydra.nixos.org/build/287536155
✔              gdal-3.10.1  2025-02-02  https://hydra.nixos.org/build/287511207
✔              gdal-3.10.1  2025-02-02  https://hydra.nixos.org/build/287496842
✖ (Failed)     gdal-3.10.1  2025-01-26  https://hydra.nixos.org/build/286425977
```
