From: "admercs" <adam.michael.erickson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/79] update
Date: Thu, 09 May 2024 22:31:08 +0000
Message-ID: <310445.patch.738191c90100@nixpkgs.nixlore.dev>
In-Reply-To: <310445@nixpkgs.nixlore.dev>
References: <310445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310445/commits/738191c90100bdcd08a1de6ee9711db084f9b58b
X-GitHub-Login: admercs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/README.md b/README.md
index 2cdfde3dd64c..4587e71c6700 100644
--- a/README.md
+++ b/README.md
@@ -29,15 +29,19 @@
 
 ## Operational Modes
 
-The Botnix OS will be available in five different variants:
+The Botnix OS will be available in seven different operational modes or flavours:
 
 * Agent
 * Orchestrator
+* Knowledgebase
 * Monitor
 * Simulator (via [AutonomySim](https://github.com/nervosys/AutonomySim))
+* Trainer
 * Developer
 
-At present, we are focusing on the `Agent` mode. Each of the modes reflects different use cases within the realm of autonomous systems.
+Each of the modes involves specialized configurations that reflect their use cases within the realm of autonomous systems.
+
+At present, we are focusing on the `Agent` mode.
 
 ## Getting Started
 
@@ -135,7 +139,7 @@ A manuscript on the design and implementation of `Botnix` is forthcoming.
 
 - [x] Remove bloat not application to intelligent robotic systems, focus on a single desktop environment (Gnome)
 - [ ] Create `Botpkgs` reduced to domain-specific security-audited packages
-- [ ] Create OS flavours with sane defaults: Agent, Orchestrator, Simulator
+- [ ] Create OS flavours with sane defaults: Agent, Orchestrator, Knowledgebase, Monitor, Simulator, Trainer, Developer
 - [ ] Add pinned libraries, APIs, tools for artificial intelligence (AI) in robotics
   - [ ] C++ (C++20: gcc-12, clang-17)
   - [ ] Rust 1.73.0, Ferrocene
