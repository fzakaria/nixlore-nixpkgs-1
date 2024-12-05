From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.packagesFromDirectoryRecursive: refactor (v2)
Date: Thu, 05 Dec 2024 20:16:37 +0000
Message-ID: <361424.c2521308983@nixpkgs.nixlore.dev>
In-Reply-To: <361424@nixpkgs.nixlore.dev>
References: <361424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361424#issuecomment-2521308983
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gabriella439, as you reviewed the o.g. PR, would you be willing to review this?
The only difference is the removal of `assert pathIsDirectory directory;`
