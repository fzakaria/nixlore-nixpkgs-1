From: "myxzos" <myxzos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request (incus): Add an Option for Declarative Instance Creation in the `incus` Module
Date: Mon, 03 Mar 2025 21:32:59 +0000
Message-ID: <386841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386841
X-GitHub-Login: myxzos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `incus` module in NixOS includes the `preseed` option, which allows for the declarative initialization of the Incus configuration and follows the accepted Incus initialization script format. However, **instances cannot be created** through this method.

I propose adding a new option to the `incus` module specifically for **declarative instance creation**. This would allow users to define **Incus containers and VMs** (including their configurations, resources, devices, etc.) directly within the NixOS configuration, providing a more comprehensive and fully declarative experience.

This feature would streamline workflows and enhance the integration of **Incus** within NixOS, making it easier to manage both configuration and instances from a single location.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/386841
