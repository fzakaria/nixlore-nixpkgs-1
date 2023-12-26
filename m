From: "Hakky54" <Hakky54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certificate-ripper: init at 2.2.0
Date: Tue, 26 Dec 2023 12:27:11 +0000
Message-ID: <276299.c1869509753@nixpkgs.nixlore.dev>
In-Reply-To: <276299@nixpkgs.nixlore.dev>
References: <276299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276299#issuecomment-1869509753
X-GitHub-Login: Hakky54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, it looks good to me. I think this is much better then using the jar wrapper as it will be really fast when being executed. However the only difference compared to my configuration is the missing native build arts, see below:
```
-H:Name=crip
```

Let's give it a shot. If it works you can share the executables with me so I can run it on every operating system if needed.
