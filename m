From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: revert to electron_33
Date: Mon, 10 Feb 2025 22:23:40 +0000
Message-ID: <380991.r2607315111@nixpkgs.nixlore.dev>
In-Reply-To: <380991@nixpkgs.nixlore.dev>
References: <380991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380991#pullrequestreview-2607315111
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not sure whether this could lead to issues, but vesktop seems to use electron 34, judging by their [package.json](https://github.com/Vencord/Vesktop/blob/8938fe27b24b815c70c42d2d0b8d75abd1951e7c/package.json#L42). just wanted to point that out
