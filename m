From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Sat, 09 Mar 2024 23:19:19 +0000
Message-ID: <278108.r1926335727@nixpkgs.nixlore.dev>
In-Reply-To: <278108@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#pullrequestreview-1926335727
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

autoPatchelfHook looks good -- not sure what is going on with all the uses of `finallAttrs.pname` but i guess it doesn't really matter.

Reviewed-by: ghost <ghost@users.noreply.github.com>
