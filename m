From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: let `getAttrs` ignore nonexistent keys
Date: Thu, 03 Oct 2024 13:48:27 +0000
Message-ID: <345535.c2391474729@nixpkgs.nixlore.dev>
In-Reply-To: <345535@nixpkgs.nixlore.dev>
References: <345535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345535#issuecomment-2391474729
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for the time being

If you need it for other code, I recommend putting it locally in a let binding for the time being, with a comment pointing to this discussion.
That way we keep `lib` simple by default.
I'd like to hear @infinisil's thoughts, and I hope we can decide something soon.
