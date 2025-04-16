From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trakkr: init at 0.1.7
Date: Wed, 16 Apr 2025 21:12:07 +0000
Message-ID: <386708.c2810806865@nixpkgs.nixlore.dev>
In-Reply-To: <386708@nixpkgs.nixlore.dev>
References: <386708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386708#issuecomment-2810806865
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So this does build now, but it still doesnt work.
> 
> I started Trakkr, and it gave me the following error messages in the terminal followed by a blank application window.

This error + blank window is because it can't find the journal files in the directory. It happened to me while making Rhee changes on a machine that didn't have E: D installed. Once I ran it on my gaming machine where I had some journal files everything worked. 

It's a bit too verbose in some cases but what you care about is
```
No journal files found
```

Did you set the path correctly? It doesn't append `Saved Games/Frontier Developments/Elite Dangerous` to the path, it has to be a full path to the journal folder instead.
