From: "shobu13" <shobu13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [DRAFT] wpaperd: added dependencies for AVIF support
Date: Tue, 08 Jul 2025 16:48:13 +0000
Message-ID: <423535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423535
X-GitHub-Login: shobu13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added **dav1d** _build dependency_ and **avif** _build flag_ to allow _wpaper_ to support avif image as input.
sources:
https://github.com/danyspin97/wpaperd?tab=readme-ov-file#dependencies
https://github.com/danyspin97/wpaperd?tab=readme-ov-file#image-formats-support
https://github.com/image-rs/image/blob/main/README.md#supported-image-formats

---
GitHub: https://github.com/NixOS/nixpkgs/pull/423535
base-commit: 29e290002bfff26af1db6f64d070698019460302
