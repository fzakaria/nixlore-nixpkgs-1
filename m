From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libpinyin due to Berkeley DB uid field in generated index files
Date: Tue, 15 Apr 2025 12:05:56 +0000
Message-ID: <398375.c2804823527@nixpkgs.nixlore.dev>
In-Reply-To: <398375@nixpkgs.nixlore.dev>
References: <398375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398375#issuecomment-2804823527
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, so you want to track replacing BDB in other packages in this ticket as well?
This would be ideal. Other distros have similar tracking issues regarding BDB usage, and since every package that generates a Berkeley database is by definition unreproducible, it'd be good for us to catch up and remove/fix BDB in Nixpkgs.
