From: "bglebrun" <bglebrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multiviewer-for-f1: add update script
Date: Wed, 11 Dec 2024 08:37:13 +0000
Message-ID: <336246.r2491210382@nixpkgs.nixlore.dev>
In-Reply-To: <336246@nixpkgs.nixlore.dev>
References: <336246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336246#pullrequestreview-2491210382
X-GitHub-Login: bglebrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Script should now check for current version to latest and omit the package pull and update if no update is necessary
