From: "txkyel" <txkyel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch to fix misclassification of some zip files
Date: Mon, 28 Apr 2025 16:14:22 +0000
Message-ID: <402318.c2835783307@nixpkgs.nixlore.dev>
In-Reply-To: <402318@nixpkgs.nixlore.dev>
References: <402318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402318#issuecomment-2835783307
X-GitHub-Login: txkyel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you only take this info from the PR or did you test yazi with this patch to file applied? Does it recognize zip files again?

I haven't tested `yazi` with the patch applied to `file`. If you know how I could build `yazi` without having to rebuild all the packages depending on `file` let me know, otherwise my system is unable to do so. I assume however that this patch will work for yazi since the files are passed to `file` as an [arg](https://github.com/sxyazi/yazi/blob/54687181b3d312481d2eae201656b2765804543a/yazi-plugin/preset/plugins/mime.lua#L18-L19).
