From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: _decimal extension module gets removed on darwin
Date: Thu, 07 Nov 2024 02:30:06 +0000
Message-ID: <354088.c2461188843@nixpkgs.nixlore.dev>
In-Reply-To: <354088@nixpkgs.nixlore.dev>
References: <354088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354088#issuecomment-2461188843
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there something funky with the libmpdec package’s install name?

Yes:

```
Load command 3                                                                  
          cmd LC_ID_DYLIB                                                       
      cmdsize 48                                                                
         name @rpath/libmpdec.4.dylib (offset 24)                               
   time stamp 1 Thu Jan  1 01:00:01 1970                                        
      current version 4.0.0                                                     
compatibility version 4.0.0
```
