From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpinyin: replace db with kyotocabinet for reproducibility
Date: Sat, 30 Aug 2025 10:58:36 +0000
Message-ID: <398909.c3239189318@nixpkgs.nixlore.dev>
In-Reply-To: <398909@nixpkgs.nixlore.dev>
References: <398909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398909#issuecomment-3239189318
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. In that case I think nobody knows how to patch BDB and we should focus on migrating to KyotoCabinet instead.

I packaged up the migration tool mentioned earlier as https://codeberg.org/raboof/bdbtokyotodb - could you test if that indeed works?
