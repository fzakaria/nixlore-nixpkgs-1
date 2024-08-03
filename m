From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python3Packages.mtcnn: init at 0.1.1; python3Packages.retinaface: init at 0.0.17; python3Packages.deepface: init at 0.0.92; python3Packages.tf-keras: fix dependencies
Date: Sat, 03 Aug 2024 19:30:59 +0000
Message-ID: <331179.c2267112631@nixpkgs.nixlore.dev>
In-Reply-To: <331179@nixpkgs.nixlore.dev>
References: <331179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331179#issuecomment-2267112631
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @GaetanLepage @Sigmanificient why is there no tensorflow.keras? Can you help me on this?
> 
> I fear that this `tensorflow.keras` module only exists in recent versions of `tensorflow`. Unfortunately, we have a pretty outdated one (2.13.0). One option would be to use `tensorflow-bin`...

I tried, but tensorflow-bin is also basically broken.

![image](https://github.com/user-attachments/assets/6b7b09f1-a30d-4177-b448-05a13fbc7593)
