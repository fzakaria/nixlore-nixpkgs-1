From: "JoeDupuis" <JoeDupuis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rexml missing strscan
Date: Fri, 14 Jun 2024 04:27:06 +0000
Message-ID: <319714.c2167187065@nixpkgs.nixlore.dev>
In-Reply-To: <319714@nixpkgs.nixlore.dev>
References: <319714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319714#issuecomment-2167187065
X-GitHub-Login: JoeDupuis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shoot! 
Looks like it's already fixed upstream: 
https://github.com/ruby/rexml/issues/132
https://github.com/ruby/rexml/issues/131
https://github.com/ruby/rexml/commit/f1df7d13b3e57a5e059273d2f0870163c08d7420#diff-75d0a867bbfd5e375164c17cf7a9df96761fb050e7308f3918ad6fe1fe12d27dL58

Looking to submit another upgrade PR. 
I just want to check if there would have been a way to catch this, so that it doesn't happen again.
