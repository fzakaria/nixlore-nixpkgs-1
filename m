From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Renaming "nix" to "nix language" when it refers to the language
Date: Tue, 15 Oct 2024 01:13:53 +0000
Message-ID: <301574.c2412621887@nixpkgs.nixlore.dev>
In-Reply-To: <301574@nixpkgs.nixlore.dev>
References: <301574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301574#issuecomment-2412621887
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I crafted a GitHub search query that theoretically matches everything this PR looks for:

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%2F%5CbNix%5Cb%2F+path%3A*.md+NOT+%2F%60.*nix.*%60%2F+NOT+%2FNix+%28language%7Cderivation%7Cexpression%7Cpackage%7Cstore%29%2F+NOT+%22Nix+store%22+NOT+%22%2Fnix%2Fstore%22+NOT+%22%60%60%60nix%22&type=code

GitHub Search doesn't have facilities for excluding based on multilines, so there are some false positives.
