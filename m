From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/72] devcontainer: Add libfuse (#64)
Date: Tue, 01 Apr 2025 12:37:31 +0000
Message-ID: <395161.patch.98b5979d9652@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/98b5979d9652e6b51cd240e5a7dfa5289cbc9303
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .devcontainer/Dockerfile | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.devcontainer/Dockerfile b/.devcontainer/Dockerfile
index 783131a658a7..0edc89f57220 100644
--- a/.devcontainer/Dockerfile
+++ b/.devcontainer/Dockerfile
@@ -3,3 +3,6 @@ FROM mcr.microsoft.com/devcontainers/cpp:1-ubuntu-24.04
 # Install gcc 14
 COPY ./install-gcc.sh /tmp/
 RUN  chmod +x /tmp/install-gcc.sh && /tmp/install-gcc.sh && rm -f /tmp/install-gcc.sh
+
+# Install fuse
+RUN apt-get -y install libfuse-dev
\ No newline at end of file
