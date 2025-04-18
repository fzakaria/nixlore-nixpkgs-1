From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpinyin: replace db with kyotocabinet for reproducibility
Date: Fri, 18 Apr 2025 08:51:37 +0000
Message-ID: <398909.c2814950170@nixpkgs.nixlore.dev>
In-Reply-To: <398909@nixpkgs.nixlore.dev>
References: <398909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398909#issuecomment-2814950170
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aah gotcha. I think it already has code to remove those when the file format no longer matches (https://github.com/libpinyin/libpinyin/blob/main/src/pinyin.cpp#L180-L200). I'm not sure how important it is to migrate that data? It seems upstream decided not to...
