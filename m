From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manga-tui: init at 0.2.0
Date: Mon, 19 Aug 2024 08:04:37 +0000
Message-ID: <334706.c2295923678@nixpkgs.nixlore.dev>
In-Reply-To: <334706@nixpkgs.nixlore.dev>
References: <334706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334706#issuecomment-2295923678
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we fix the ratatui stuff upstream so we don't need to include `Cargo.lock` for a [1 line diff](https://github.com/benjajaja/ratatui-image/commit/4d3f6eb2a454fa28e452e04a9b6c7579aef02939)?

I'm not sure if upstreaming that diff is even worth it. Because then we would be forcing lock ratui-image upstream to a singular version when they still support many.
