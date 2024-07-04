From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ooklaserver: init at 2.11.1.2
Date: Thu, 04 Jul 2024 00:45:30 +0000
Message-ID: <324410.c2207697892@nixpkgs.nixlore.dev>
In-Reply-To: <324410@nixpkgs.nixlore.dev>
References: <324410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324410#issuecomment-2207697892
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it might not need the `autoPatchelfHook`. Tried building without that and it is working(the resultbinary). How should I really testing that(?)
