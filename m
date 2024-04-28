From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuifimanager: 4.0.0 -> 4.0.5
Date: Sun, 28 Apr 2024 15:33:09 +0000
Message-ID: <307438.c2081522188@nixpkgs.nixlore.dev>
In-Reply-To: <307438@nixpkgs.nixlore.dev>
References: <307438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307438#issuecomment-2081522188
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Any specific concerns other than adding a few dependencies?
> > 
> > 
> > Since it is experimental, shouldn't be it treated in a specific way? I know some packages has boolean inputs, but i dont get how it works
> 
> If the dependencies are small in size, we usually don't bother. If you want to make them conditional (only added if explicitly enabled), you can grep `x11Support` for examples.

Due to the way terminal drag & drop works, it adds quite a few dependencies, including Qt
One of the experimental dependency also breaks for darwin
