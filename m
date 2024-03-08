From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `zulu8` with JavaFX
Date: Fri, 08 Mar 2024 08:37:31 +0000
Message-ID: <294234.c1985272695@nixpkgs.nixlore.dev>
In-Reply-To: <294234@nixpkgs.nixlore.dev>
References: <294234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294234#issuecomment-1985272695
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, there's actually `autoPatchelfIgnoreMissingDeps` for that. Would you please test if #294241 works?
