From: "johnnyfleet" <johnnyfleet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluemail: Redirect of OAuth flow fails
Date: Mon, 26 May 2025 04:14:22 +0000
Message-ID: <411000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411000
X-GitHub-Login: johnnyfleet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am facing an issue with Bluemail where I can't successfully complete the OAuth flow for a Gmail account. 

Is there something further I need to configure? 

### Steps to reproduce

1. I open Bluemail. 
2. Choose to add account - enter google email
3. Redirect to browser. Log in using gmail account. 
4. Approve scopes and access
5. System prompts what app to open for redirect. I choose bluemail
6. Bluemail doesn't respond. Stuck waiting for response (circle). 

I have tried both chrome and firefox as default browsers, same option. 

I have tried using Bluemail magic link to log in - same issue.

I have tried on a Manjaro instance to confirm issue isn't with Bluemail, but something with my setup. 

### Expected behaviour

Redirect completes and Bluemail email signup completes. 

### Screenshots

![Image](https://github.com/user-attachments/assets/bd033a8e-8f5f-4159-b51d-76a09afbe52c)

![Image](https://github.com/user-attachments/assets/3908048d-4d7f-447a-839e-79f9f2ba1482)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20250523.063f43f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/khwrmv3vkmc60ig18h90rf0iadis95na-source`

Using KDE Plasma 6

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411000
