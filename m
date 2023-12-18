From: "uggwar" <uggwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vulkan-tools-lunarg is missing applications
Date: Mon, 18 Dec 2023 12:41:11 +0000
Message-ID: <275187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275187
X-GitHub-Login: uggwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Add vulkan-tools-lunarg to a devshell and see that the only executable it provides is vkvia. It should also at least build and provice vkconfig

### Steps To Reproduce

Steps to reproduce the behavior:
1. Add vulkan-tools-lunarg to a devshell
2. Try to execute vkconfig to debug your vulkan application
3. See that it is not found in your path

### Expected behavior

I expected vkconfig to be built and included in the vulkan-tools-lunarg derivation


### Notify maintainers

@expipiplus1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275187
