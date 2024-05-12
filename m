From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undocker: 1.0.4 -> 1.2.2
Date: Sun, 12 May 2024 17:36:49 +0000
Message-ID: <310567.c2106322901@nixpkgs.nixlore.dev>
In-Reply-To: <310567@nixpkgs.nixlore.dev>
References: <310567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310567#issuecomment-2106322901
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're more likely to have problems by stuffing a value in there that clearly doesn't belong there. We already have a VSN, so let’s put a hash there that is obviously wrong, for example, all 0s.
