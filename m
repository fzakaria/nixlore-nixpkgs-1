From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing AWS AMIs for nixos 23.11
Date: Wed, 20 Dec 2023 06:30:40 +0000
Message-ID: <275574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275574
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

There are no AWS AMIs for nixos 23.11.
Given that nixos 23.04 is deprecated, the only ways to deploy a nixos 23.11 machine in AWS now is to either create your own AMI, or to deploy a nixos 23.04 AMI and to upgrade it, incurring both high CPU usage and large amounts of network traffic from the machine.

### Expected behavior

That AMIs exist, as alluded to in the documentation (and the official download site). 


### Notify maintainers
@RaitoBezarius @AmineChikhaoui @arianvp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275574
