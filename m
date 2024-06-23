From: "dupdrop" <dupdrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: License of `ibmcloud-cli`
Date: Sun, 23 Jun 2024 16:03:53 +0000
Message-ID: <321992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321992
X-GitHub-Login: dupdrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(posted originally on the [discourse][10], copied my message here because it should probably be an issue)


Hello,

The package `ibmcloud-cli` is marked with the license `Apache License 2.0`, which is at face value true according to [their release page on github][1]. However like you can see, this is only a release page that provides binaries, and there is no source code to be found. See [issue 162][2], [issue 156][3], [issue 104][4].

To my understanding, since there is no source provided, it is the binaries themselves that are licensed under Apache 2, and not the source.

I doubt that personally I would consider this "free software", but at the very least, it is different from what my expectation would be for software licensed as Apache 2, since it is clearly not open source.

I suggest it would be marked somehow differently with regards to the license. Probably marked unfree as well, though it's not absolutely clear to me if it is indeed so.


[1]: https://github.com/IBM-Cloud/ibm-cloud-cli-release
[2]: https://github.com/IBM-Cloud/ibm-cloud-cli-release/issues/162
[3]: https://github.com/IBM-Cloud/ibm-cloud-cli-release/issues/156
[4]: https://github.com/IBM-Cloud/ibm-cloud-cli-release/issues/104


[10]: https://discourse.nixos.org/t/about-the-license-of-ibmcloud-cli/47489

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321992
