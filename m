From: "admercs" <adam.michael.erickson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/79] update README
Date: Thu, 09 May 2024 22:31:10 +0000
Message-ID: <310445.patch.7cce75199ce2@nixpkgs.nixlore.dev>
In-Reply-To: <310445@nixpkgs.nixlore.dev>
References: <310445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310445/commits/7cce75199ce200307106038f1055414d7df88d3c
X-GitHub-Login: admercs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md | 38 ++++++++++++++++++++++++--------------
 1 file changed, 24 insertions(+), 14 deletions(-)

diff --git a/README.md b/README.md
index 704cbd8164dd..332ea2830431 100644
--- a/README.md
+++ b/README.md
@@ -14,9 +14,10 @@
 
 ## Announcements
 
+* _Welcome to Botnix!_
 * We are working on our first major release: `Botnix 1.0 Torbjörn` (pronounced *torr-beyourn*, meaning "Bear of Thor") &#128059;
 * `Botnix` works out-of-the-box using standard `NixOS` conventions and is currently in active development.
-* Join us in building the future of robot operating systems! See the [Contributing](#contributing) section.
+* Join us in building the future of robot operating systems! See the [Contributing](#contributing) section. We welcome contributions from all.
 
 ## Vision
 
@@ -28,7 +29,11 @@
 
 `Botnix` is designed with the future in mind. As a community of [Builders](https://a16z.com/its-time-to-build/), we aim to accelerate the development and deployment of AI for robotics. The `Botnix` software and community are free and open-source. We welcome contributions from all individuals, organizations, and industries. *We are grateful for your support!*
 
-## Operational Modes
+## Getting Started
+
+Coming soon.
+
+### Operational Modes
 
 The Botnix OS will be available in seven different operational modes or flavours:
 
@@ -44,14 +49,28 @@ Each of the modes involves specialized configurations that reflect their use cas
 
 At present, we are focusing on the `Agent` mode.
 
-## Getting Started
+## Documentation
 
-Coming soon.
+Below you can find documentation for Robotics Linux (`Botnix`), Robotics Packages (`Botpkgs`), and `AutonomySim` from [Nervosys](https://nervosys.ai/), as well as related [NixOS Foundation](https://nixos.org/community/index.html) projects.
 
-## Documentation
+### Botnix and Botpkgs
 
 Coming soon.
 
+* [Botnix and Botpkgs Manual](#documentation) - To be hosted here: https://nervosys.github.io/Botnix
+
+### AutonomySim
+
+`Botnix` is only half of the equation in developing and deploying autonomous systems for the real world. `Botnix` is designed to be co-developed and integrated with [`AutonomySim`](https://github.com/nervosys/AutonomySim/), the simulation engine for autonomous systems, for which documentation can be found below.
+
+* [AutonomySim](https://nervosys.github.io/AutonomySim) - The simulation engine for autonomous systems
+
+### NixOS, Nixpkgs, Nix
+
+* [NixOS Manual](https://nixos.org/nixos/manual/) - how to install, configure, and maintain a purely-functional Linux distribution
+* [Nixpkgs Manual](https://nixos.org/nixpkgs/manual/) - contributing to Nixpkgs and using programming-language-specific Nix expressions
+* [Nix Manual](https://nixos.org/nix/manual/) - how to write Nix expressions (programs), and how to use Nix command line tools
+
 ## Why Botnix?
 
 Like many of you, we are thrilled about recent advances in open-source AI and robotics, but have run across some challenges along the way:
@@ -72,19 +91,10 @@ After careful consideration, we decided that the focus of `Botnix` substantially
 
 Last, we felt that the Apache 2.0 license might be better suited to commercial adoption.
 
-## Manuals
-
-* [Botnix Manual]() - coming soon
-* [Botpkgs Manual]() - coming soon
-* [NixOS Manual](https://nixos.org/nixos/manual/) - how to install, configure, and maintain a purely-functional Linux distribution
-* [Nixpkgs Manual](https://nixos.org/nixpkgs/manual/) - contributing to Nixpkgs and using programming-language-specific Nix expressions
-* [Nix Manual](https://nixos.org/nix/manual/) - how to write Nix expressions (programs), and how to use Nix command line tools
-
 ## Related Projects
 
 All official `NixOS` project sources are maintained at the [NixOS organization](https://github.com/NixOS/) on GitHub:
 
-* [AutonomySim](https://github.com/nervosys/AutonomySim/) - the simulation engine for autonomous systems
 * [Nix](https://github.com/NixOS/nix/) - a purely functional package manager
 * [NixOps](https://github.com/NixOS/nixops/) - a tool to remotely deploy NixOS machines
 * [NixOS hardware](https://github.com/NixOS/nixos-hardware/) - NixOS profiles to optimize settings for different hardware
