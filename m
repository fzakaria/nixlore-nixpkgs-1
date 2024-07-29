From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.12.7_=E2=86=92_2.13.2?=
Date: Mon, 29 Jul 2024 10:27:57 +0000
Message-ID: <326637.c2255564768@nixpkgs.nixlore.dev>
In-Reply-To: <326637@nixpkgs.nixlore.dev>
References: <326637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326637#issuecomment-2255564768
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [x]  libspatialite: it's missing zlib right now but mainly it's missing the libxml2 http API.
>   ```
>   [...]/libspatialite.so: undefined reference to `xmlNanoHTTPCleanup'
>   ```
>   
>   
>       
>         
>       
>   
>         
>       
>   
>       
>     
>   /cc maintainers (subset for now): @dotlambda, @imincik
>   [[staging-next] Fix libspatialite build #330337](https://github.com/NixOS/nixpkgs/pull/330337)

Sorry, just returned from vacation. Thanks for fix.
