From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: ffmpeg_6 -> ffmpeg_7
Date: Wed, 28 Aug 2024 05:36:53 +0000
Message-ID: <337855.r2265182631@nixpkgs.nixlore.dev>
In-Reply-To: <337855@nixpkgs.nixlore.dev>
References: <337855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337855#pullrequestreview-2265182631
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This generally LGTM but we need to do a little more QA as we should verify that we don't cause any additional build failures by doing this.

Building an entire eval on at least one Linux platform would be on order. Technically, I think building direct dependants ought to be enough but I don't immediately know how to realise that.
