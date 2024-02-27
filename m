From: "moekhalil" <moekhalil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: 452.0.1 -> 466.0.0
Date: Tue, 27 Feb 2024 19:23:54 +0000
Message-ID: <291903.c1967442574@nixpkgs.nixlore.dev>
In-Reply-To: <291903@nixpkgs.nixlore.dev>
References: <291903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291903#issuecomment-1967442574
X-GitHub-Login: moekhalil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is required for me to run, or the approver, but I did it anyway: 

**after running the cmd**: `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
the output of the result.json file is:
```sh
> cat report.json
  {
    "blacklisted": [],
    "broken": [],
    "built": [
      "cve-bin-tool",
      "cve-bin-tool.dist",
      "google-cloud-sdk",
      "google-cloud-sdk-gce"
    ],
    "extra-nixpkgs-config": null,
    "failed": [],
    "non-existent": [],
    "pr": null,
    "system": "x86_64-linux",
    "tests": []
  }
  ```
  
  Also, a quick check on the built binaries looks good.
  
  **google-cloud-sdk**
  ```sh
> ./results/google-cloud-sdk/bin/gcloud --version
Google Cloud SDK 466.0.0
bq 2.0.101
bundled-python3-unix 3.11.7
core 2024.02.26
gcloud-crc32c 1.0.0
gsutil 5.27
```
**google-cloud-sdk-gce**
```sh
> ./results/google-cloud-sdk-gce/bin/gcloud --version
Google Cloud SDK 466.0.0
bq 2.0.101
bundled-python3-unix 3.11.7
core 2024.02.26
gcloud-crc32c 1.0.0
gsutil 5.27
```
