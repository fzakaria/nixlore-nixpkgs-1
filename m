From: "Herschenglime" <Herschenglime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications (gnome related possibly) don't work after update
Date: Thu, 05 Dec 2024 21:17:27 +0000
Message-ID: <353990.c2521468682@nixpkgs.nixlore.dev>
In-Reply-To: <353990@nixpkgs.nixlore.dev>
References: <353990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353990#issuecomment-2521468682
X-GitHub-Login: Herschenglime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although after manually specifying that driver version, it is still broken in X11 with the same error specified by @chr314.

`GSK_RENDERER=gl` still results in the same issue. For it to launch properly, I had to use
```
GSK_RENDERER=cairo nautilus
```

as suggested by [this stackoverflow post](https://unix.stackexchange.com/a/785348). Hopefully this is fixed soon, but it may be a lingering upstream error with Gnome.
