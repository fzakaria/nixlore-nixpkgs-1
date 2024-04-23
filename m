From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Tue, 23 Apr 2024 11:49:59 +0000
Message-ID: <306197.c2072089030@nixpkgs.nixlore.dev>
In-Reply-To: <306197@nixpkgs.nixlore.dev>
References: <306197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306197#issuecomment-2072089030
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this is fine to target master already, the updates can be merged without any risk. Once the current staging-next cycle is merged the default extension versions will include 46, but there won't be any conflicts from doing these updates early.

(you will need to carefully rebase to only include the update commit, I believe contributing.md has a guide on how to do this)
