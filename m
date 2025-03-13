From: "C0Florent" <C0Florent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-repart: documentation is incorrect about upstream options
Date: Thu, 13 Mar 2025 23:13:57 +0000
Message-ID: <389478.c2722889581@nixpkgs.nixlore.dev>
In-Reply-To: <389478@nixpkgs.nixlore.dev>
References: <389478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389478#issuecomment-2722889581
X-GitHub-Login: C0Florent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understood correctly, such a change would be an option:

```diff

 type = 
   with lib.types; 
   attrsOf ( 
     attrsOf (oneOf [ 
       str 
       int 
       bool 
+      (listOf str)
     ]) 
   ); 
```
