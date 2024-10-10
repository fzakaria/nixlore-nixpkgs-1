From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 1.46.3 -> 2.0.0, deno_1: init at 1.46.3
Date: Thu, 10 Oct 2024 10:59:25 +0000
Message-ID: <347484.c2404777102@nixpkgs.nixlore.dev>
In-Reply-To: <347484@nixpkgs.nixlore.dev>
References: <347484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347484#issuecomment-2404777102
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some context for the PR and why the plan is to drop `deno_1` before 24.11 (or earlier)

![image](https://github.com/user-attachments/assets/752bf8b1-587f-4c53-9b48-2471688fb961)

If you would like to use `deno_1` after it's been dropped from nixpkgs, the power of nix allows you to trivially pull in old packages.
After merging PR dropping `deno_1` I'll provide a snippet which references the oldest commit with `deno_1`
