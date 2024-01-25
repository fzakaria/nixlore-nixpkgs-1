From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzdb: init at 0-unstable-2020-02-26
Date: Thu, 25 Jan 2024 14:34:39 +0000
Message-ID: <283290.c1910335225@nixpkgs.nixlore.dev>
In-Reply-To: <283290@nixpkgs.nixlore.dev>
References: <283290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283290#issuecomment-1910335225
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do think a lot of the files in this project would benefit from either being moved to, or at least symlinked to `$out/share/wordlists`. But I do see that maintaining a big list of all files that are supposed to be moved there would be painful. Not sure what the best solution is. Maybe there's a good way to do it using `find`?
> 
> Also, do you suspect anyone would ever want to run the scripts here as is (i.e. should we bother to compile them during build?), or is everyone going to just use them as reference?

`wordlists` is not the correct word imho. As also those already deployed similar packages that store files in `wordlists` I think that the correct folder should be `payloads` instead of `wordlists`.
