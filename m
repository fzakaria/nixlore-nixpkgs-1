From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: stuck in "Preparing Preview" when opening the print dialog
Date: Fri, 08 Dec 2023 13:35:43 +0000
Message-ID: <272907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272907
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I hit 'Ctrl+P' in Firefox, the print preview dialog opens, but shows a spinner and the text 'Preparing Preview'. I can close the dialog with 'Escape'.

### Additional context

Removing all printers from 'system-config-printer' seems to have helped (there was one hplip printer in there), and was sufficient for me as I wanted to 'Save to PDF' anyway.

Saw the same behavior both with 'firefox-bin' and 'firefox'.

### Metadata

nixpkgs-unstable at 2c7f3c0fb7c08a0814627611d9d7d45ab6d75335

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272907
