From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue: Unable to install Davinci Resolve
Date: Sat, 20 Jan 2024 13:33:21 +0000
Message-ID: <282182.c1902095247@nixpkgs.nixlore.dev>
In-Reply-To: <282182@nixpkgs.nixlore.dev>
References: <282182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282182#issuecomment-1902095247
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was caused by a recent PR which removed the street field from the address in the package build resulting in the error. There is a fix waiting to be merged: https://github.com/NixOS/nixpkgs/pull/279741
