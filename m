From: "juliusrickert" <juliusrickert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: aws-lc
Date: Fri, 26 Apr 2024 14:31:16 +0000
Message-ID: <306992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306992
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

AWS-LC is a general-purpose cryptographic library maintained by the AWS Cryptography team for AWS and their customers. It іs based on code from the Google BoringSSL project and the OpenSSL project.
AWS-LC contains portable C implementations of algorithms needed for TLS and common applications. For performance critical algorithms, optimized assembly versions are included for x86 and ARM.

The library seems to be [part of _awscli2_'s dependencies](https://github.com/NixOS/nixpkgs/pull/121643#discussion_r628756455). This may help with packaging.

HAProxy [supports AWS-LC](https://github.com/haproxy/wiki/wiki/SSL-Libraries-Support-Status/76d5f81d6973c52dbbea7c930ac4d634ad2ac264#aws-lc) as an SSL library.

**Metadata**

* homepage URL: https://github.com/aws/aws-lc
* source URL: https://github.com/aws/aws-lc
* license: [it's complicated](https://github.com/aws/aws-lc/blob/311ca381c01957c654575cd378926ffd26a19093/LICENSE)
* platforms: unix, linux, darwin (like _boringssl_)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306992
