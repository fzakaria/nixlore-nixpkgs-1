From: "mobsenpai" <mobsenpai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redirect to Appflowy not working
Date: Wed, 30 Oct 2024 05:11:22 +0000
Message-ID: <352281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352281
X-GitHub-Login: mobsenpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using the 'magic link' to login in the Appflowy app (both stable and unstable versions). when clicking on the link provided in the mail, it doesn't redirect to appflowy making it unable to login.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch the appflowy under Hyprland
2. Add the email to login in 'Please enter your email address' field
3. Click continue
4. The link will be emailed to the provided mail, (I use firefox and open online proton mail)
5. Click on 'Login/Sign up'
6. The redirect will open a new tab and just stop there

### Expected behavior
It should redirect back to appflowy and allow me to login

### Screenshots
![image](https://github.com/user-attachments/assets/de5172a1-2d8c-4395-a827-8dd20eda5877)
![image](https://github.com/user-attachments/assets/6d6962a3-c6a2-434c-9ba0-7fc9e2114c21)
![image](https://github.com/user-attachments/assets/1216d41f-a27c-4f52-a0b8-23f6e5630733)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@DarkOnion0 - Maintainer of appflowy app

### Metadata
```nix
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.05 (Uakari), 24.05.20241006.ecbc1ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/5cypwijbjdxmr4i7ckpq1in7f09547fc-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352281
