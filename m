From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] editline: enable sigstop
Date: Tue, 28 May 2024 06:08:41 +0000
Message-ID: <314657.c2134414446@nixpkgs.nixlore.dev>
In-Reply-To: <314657@nixpkgs.nixlore.dev>
References: <314657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314657#issuecomment-2134414446
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to drop jush with the following commit message:

```
 jush: drop shell                                                       
                                                                        
 It hasn't received significant updates after its initial development 5 
 years ago. It seems more like a proof of concept of editline.          
 I was trivially able to crash the shell multiple times by providing    
 invalid syntax. Given the feature set I doubt that it has many users.  
```
