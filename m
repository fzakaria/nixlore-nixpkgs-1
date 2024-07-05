From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Containers/toolbox seems broken
Date: Fri, 05 Jul 2024 12:31:11 +0000
Message-ID: <324804.c2210794922@nixpkgs.nixlore.dev>
In-Reply-To: <324804@nixpkgs.nixlore.dev>
References: <324804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324804#issuecomment-2210794922
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only root has access to the path under ~/.local, not sure why : 
![image](https://github.com/NixOS/nixpkgs/assets/14914796/ab0f3a6c-b241-4cec-b2f2-7cfc15a8b24f)

EDIT : Groups of my user 
```
users docker kvm podman
```
