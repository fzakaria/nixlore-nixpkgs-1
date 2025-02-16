From: "Thao-Tran" <Thao-Tran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lerna: repackage with buildNpmPackage
Date: Sun, 16 Feb 2025 22:39:13 +0000
Message-ID: <381617.c2661653586@nixpkgs.nixlore.dev>
In-Reply-To: <381617@nixpkgs.nixlore.dev>
References: <381617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381617#issuecomment-2661653586
X-GitHub-Login: Thao-Tran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000  I added a v6 variant because it's the version that I need to use for my company's codebase since v8 introduced a lot of breaking changes, but I understand if having two lockfiles is too much. Let me know if you have a strong opposition to maintaining both versions and I can just keep it in my nixpkgs fork instead.

Hmm I am wondering now though, would it be considered bad practice if I changed this to point to a personal fork of `lerna` that actually provides a proper lockfile for both versions, so we don't have to keep the lockfile in the `nixpkgs` VCS?
