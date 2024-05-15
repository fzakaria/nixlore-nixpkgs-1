From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incompatible device tree overlay should be an error
Date: Wed, 15 May 2024 16:36:01 +0000
Message-ID: <311992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311992
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If you specify a device-tree overlay that doesn't match any `.dtb` the system builds with no error, but with the overlay silently not applied.

### Expected behavior
If no dtb files match the overlay, an error should be raised stating such and the build aborted.

### Additional context
I can't think of any context where the current behavior would be desirable. If the required dtb is missing, that's something the user would want to be notified of immediately. If the overlay is incorrectly specified, similarly that's something the user would want to know.

In case there is a situation where this is useful, maybe an option to make it non-fatal and have it fatal by default would be possible.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311992
