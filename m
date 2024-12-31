From: "joygnu" <joygnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Tue, 31 Dec 2024 19:09:45 +0000
Message-ID: <350966.c2566665994@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#issuecomment-2566665994
X-GitHub-Login: joygnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @genga898 It built successfully, and I was able to launch it, but I'm still encountering the same error: https://kappa.lol/X_zzr
> 
> The EGL error or the one about weird launcher behavior? Also you can try adding `gegl` to the `propagatedBuildInputs` and also at the top as part of the dependencies.

I’m still encountering the EGL error even after adding `gegl` to `propagatedBuildInputs`. By the way, you can whitelist it until next year.

![image](https://github.com/user-attachments/assets/713bf10f-1293-4feb-bf22-7116f1bf0c19)
