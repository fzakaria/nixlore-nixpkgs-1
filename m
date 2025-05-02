From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] terraform-providers: special case for aws to use go123
Date: Fri, 02 May 2025 22:18:18 +0000
Message-ID: <403761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403761
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

terraform-providers updates have been broken for aws. Context is here: https://github.com/NixOS/nixpkgs/pull/397429#issuecomment-2845822808 and fix is proposed by @zowoq 

## Things done
- Added exception for the aws provider.
- Tested that the update-provider script succeeds to allow automatic updates again.
- Tested that the resulting terraform-provider-aws-5.97.0 can be built.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/403761
base-commit: 70646658006b726e0c7a664de260e4ceb584602d
