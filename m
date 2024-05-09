From: "Adam Erickson" <5751456+admercs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/79] Update README.md update
Date: Thu, 09 May 2024 22:30:48 +0000
Message-ID: <310445.patch.2b8144137249@nixpkgs.nixlore.dev>
In-Reply-To: <310445@nixpkgs.nixlore.dev>
References: <310445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310445/commits/2b8144137249e28e2bc7e90c136c6bd27a9f886e
X-GitHub-Login: admercs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md | 141 ++++++++++++++++++++++++++----------------------------
 1 file changed, 67 insertions(+), 74 deletions(-)

diff --git a/README.md b/README.md
index 5e616eff2f52..7f8c96c88238 100644
--- a/README.md
+++ b/README.md
@@ -1,100 +1,93 @@
-<p align="center">
-  <a href="https://nixos.org#gh-light-mode-only">
-    <img src="https://raw.githubusercontent.com/NixOS/nixos-homepage/master/logo/nixos-hires.png" width="500px" alt="NixOS logo"/>
-  </a>
-  <a href="https://nixos.org#gh-dark-mode-only">
-    <img src="https://raw.githubusercontent.com/NixOS/nixos-artwork/master/logo/nixos-white.png" width="500px" alt="NixOS logo"/>
-  </a>
-</p>
-
-<p align="center">
-  <a href="https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md"><img src="https://img.shields.io/github/contributors-anon/NixOS/nixpkgs" alt="Contributors badge" /></a>
-  <a href="https://opencollective.com/nixos"><img src="https://opencollective.com/nixos/tiers/supporter/badge.svg?label=supporters&color=brightgreen" alt="Open Collective supporters" /></a>
-</p>
-
-[Nixpkgs](https://github.com/nixos/nixpkgs) is a collection of over
-80,000 software packages that can be installed with the
-[Nix](https://nixos.org/nix/) package manager. It also implements
-[NixOS](https://nixos.org/nixos/), a purely-functional Linux distribution.
-
-# Manuals
-
-* [NixOS Manual](https://nixos.org/nixos/manual) - how to install, configure, and maintain a purely-functional Linux distribution
+# Botnix OS: the Nix-based Linux distribution for intelligent robotic systems
+
+The Botnix operating system (OS) is the first Linux distribution focused on *intelligent robotic systems*, also known as
+*autonomous systems* or as *embodiment* in the artificial intelligence (AI) community. Botnix is an abbreviation for
+("Robot Linux"). Our goal is to create the ideal OS for modern robotic systems, built atop the widely deployed and
+battle-tested Linux kernel. While compute constraints historically limited robotic systems to underpowered microcontrollers
+running legacy real-time OSes, these constraints are rapidly vanishing with development of new low-power processor
+architectures including hardware accelerators, unified memory, and high-speed interconnects. Botnix is designed with this
+future in mind. We aim to accelerate technological progress.
+
+Botnix is first OS with native, batteries-included support for robotics and artificial intelligence (AI). In future
+iterations, we hope to bring robotics and AI software into the core of the OS at both the high (user-mode) and low
+(kernel-mode) levels. To make this happen, we are reaching out to the community to recruit talented contributors.
+*We need your help*.
+
+In short, [Botnix](https://github.com/nervosys/botnix/) is a purely-functional Linux distribution based on the [Nix](https://nixos.org/nix/)
+package manager and a domain-specific subset of the [Nixpkgs](https://github.com/nixos/nixpkgs/) software repository.
+It represents a paired down, narrowly focused subset of NixOS.
+
+# Why Botnix?
+
+After careful consideration, we have decided that our focus substantially differs from that of the NixOS community given our sole
+focus on robotics and artificial intelligence (AI). There are numerous drivers and applications that are relevant to a
+general-purpose OS, but not to our use case. Removing this overhead allows us to be more efficient and focused on our domain.
+
+We also seek to create a new community based on the democratic values of *freedom of speech* and *freedom of affiliation* as the
+embodiment of non-discrimination in 'faceless' online communities. We pledge as a community to value all contributions equally
+regardless of the source, judged only by their merits. We believe that this is the only way forward as a community and as a society.
+
+Last, we feel that the Apache 2.0 license might be better suited to commercial adoption.
+
+# Manuals (Nix)
+
+* [NixOS Manual](https://nixos.org/nixos/manual/) - how to install, configure, and maintain a purely-functional Linux distribution
 * [Nixpkgs Manual](https://nixos.org/nixpkgs/manual/) - contributing to Nixpkgs and using programming-language-specific Nix expressions
-* [Nix Package Manager Manual](https://nixos.org/nix/manual) - how to write Nix expressions (programs), and how to use Nix command line tools
+* [Nix Manual](https://nixos.org/nix/manual/) - how to write Nix expressions (programs), and how to use Nix command line tools
 
-# Community
+# Communities (Botnix, Nix)
 
-* [Discourse Forum](https://discourse.nixos.org/)
-* [Matrix Chat](https://matrix.to/#/#community:nixos.org)
+* [Botnix Discord](https://discord.gg/mAHUWVgM/)
+* [NixOS Discourse](https://discourse.nixos.org/)
 * [NixOS Weekly](https://weekly.nixos.org/)
-* [Community-maintained wiki](https://nixos.wiki/)
-* [Community-maintained list of ways to get in touch](https://nixos.wiki/wiki/Get_In_Touch#Chat) (Discord, Telegram, IRC, etc.)
+* [NixOS community wiki](https://nixos.wiki/)
+* [NixOS community contact](https://nixos.wiki/wiki/Get_In_Touch#Chat) (Discord, Telegram, IRC, etc.)
 
-# Other Project Repositories
+# Related Projects (Nix)
 
-The sources of all official Nix-related projects are in the [NixOS
-organization on GitHub](https://github.com/NixOS/). Here are some of
-the main ones:
+All official NixOS project sources are maintained at the [NixOS organization](https://github.com/NixOS/) on GitHub:
 
-* [Nix](https://github.com/NixOS/nix) - the purely functional package manager
-* [NixOps](https://github.com/NixOS/nixops) - the tool to remotely deploy NixOS machines
-* [nixos-hardware](https://github.com/NixOS/nixos-hardware) - NixOS profiles to optimize settings for different hardware
-* [Nix RFCs](https://github.com/NixOS/rfcs) - the formal process for making substantial changes to the community
-* [NixOS homepage](https://github.com/NixOS/nixos-homepage) - the [NixOS.org](https://nixos.org) website
-* [hydra](https://github.com/NixOS/hydra) - our continuous integration system
-* [NixOS Artwork](https://github.com/NixOS/nixos-artwork) - NixOS artwork
+* [Nix](https://github.com/NixOS/nix/) - a purely functional package manager
+* [NixOps](https://github.com/NixOS/nixops/) - a tool to remotely deploy NixOS machines
+* [nixos-hardware](https://github.com/NixOS/nixos-hardware/) - NixOS profiles to optimize settings for different hardware
+* [Nix RFCs](https://github.com/NixOS/rfcs/) - the formal process for making substantial changes to the community
+* [NixOS homepage](https://github.com/NixOS/nixos-homepage/) - the [NixOS.org](https://nixos.org/) website
+* [hydra](https://github.com/NixOS/hydra/) - the NixOS continuous integration (CI) system
+* [NixOS Artwork](https://github.com/NixOS/nixos-artwork/) - the NixOS artwork
 
-# Continuous Integration and Distribution
+# Continuous Integration and Deployment (CI/CD)
 
-Nixpkgs and NixOS are built and tested by our continuous integration
-system, [Hydra](https://hydra.nixos.org/).
+Nixpkgs and NixOS are built and tested using the Nix-based [Hydra](https://hydra.nixos.org/) CI/CD system.
 
+<<<<<<< HEAD
 * [Continuous package builds for unstable/master](https://hydra.nixos.org/jobset/nixos/trunk-combined)
 * [Continuous package builds for the NixOS 23.11 release](https://hydra.nixos.org/jobset/nixos/release-23.11)
 * [Tests for unstable/master](https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents)
 * [Tests for the NixOS 23.11 release](https://hydra.nixos.org/job/nixos/release-23.11/tested#tabs-constituents)
+=======
+* [Nixpkgs builds for unstable/master](https://hydra.nixos.org/jobset/nixos/trunk-combined)
+* [Nixpkgs builds for NixOS 23.05](https://hydra.nixos.org/jobset/nixos/release-23.05)
+* [Nixpkgs tests for unstable/master](https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents)
+* [Nixpkgs tests for NixOS 23.05](https://hydra.nixos.org/job/nixos/release-23.05/tested#tabs-constituents)
+>>>>>>> f5cee62560f4 (Update README.md)
 
-Artifacts successfully built with Hydra are published to cache at
-https://cache.nixos.org/. When successful build and test criteria are
-met, the Nixpkgs expressions are distributed via [Nix
-channels](https://nixos.org/manual/nix/stable/package-management/channels.html).
+Artifacts successfully built with Hydra are published to the Nixpkgs [https://cache.nixos.org/](cache).
+When building and testing succeed, the Nixpkgs expressions are distributed via [Nix channels](https://nixos.org/manual/nix/stable/package-management/channels.html).
 
 # Contributing
 
-Nixpkgs is among the most active projects on GitHub. While thousands
-of open issues and pull requests might seem a lot at first, it helps
-consider it in the context of the scope of the project. Nixpkgs
-describes how to build tens of thousands of pieces of software and implements a
-Linux distribution. The [GitHub Insights](https://github.com/NixOS/nixpkgs/pulse)
-page gives a sense of the project activity.
+Botnix implements a Linux distribution atop a subset of NixOS, Nixpkgs, and Nix.
+The [GitHub Insights](https://github.com/nervosys/botnix/pulse/) page gives a sense of the project activity.
 
-Community contributions are always welcome through GitHub Issues and
-Pull Requests.
+Community contributions are *strongly encouraged* via GitHub Issues and Pull Requests.
 
-For more information about contributing to the project, please visit
-the [contributing page](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
+For more information about contributing to the project, please visit the [contributing page](https://github.com/nervosys/botnix/blob/master/CONTRIBUTING.md).
 
 # Donations
 
-The infrastructure for NixOS and related projects is maintained by a
-nonprofit organization, the [NixOS
-Foundation](https://nixos.org/nixos/foundation.html). To ensure the
-continuity and expansion of the NixOS infrastructure, we are looking
-for donations to our organization.
-
-You can donate to the NixOS foundation through [SEPA bank
-transfers](https://nixos.org/donate.html) or by using Open Collective:
-
-<a href="https://opencollective.com/nixos#support"><img src="https://opencollective.com/nixos/tiers/supporter.svg?width=890" /></a>
+Botnix is made possible by the Linux Foundation, NixOS Foundation, [Nervosys](https://nervosys.ai/), and countless
+contributors to related projects. *We need your support* to ensure the ongoing success of Botnix development.
 
 # License
 
-Nixpkgs is licensed under the [MIT License](COPYING).
-
-Note: MIT license does not apply to the packages built by Nixpkgs,
-merely to the files in this repository (the Nix expressions, build
-scripts, NixOS modules, etc.). It also might not apply to patches
-included in Nixpkgs, which may be derivative works of the packages to
-which they apply. The aforementioned artifacts are all covered by the
-licenses of the respective packages.
+Botnix is licensed under the [Apache 2.0 License](LICENSE).
