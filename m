From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satisfactorymodmanager: init at 3.0.3
Date: Thu, 05 Dec 2024 16:30:00 +0000
Message-ID: <348137.c2520842168@nixpkgs.nixlore.dev>
In-Reply-To: <348137@nixpkgs.nixlore.dev>
References: <348137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348137#issuecomment-2520842168
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please mark as broken for Darwin or fix:
```
       >           ./WailsContext.h:12:9: fatal error: 'WebKit/WebKit.h' file not found
       >           #import <WebKit/WebKit.h>
       >                   ^~~~~~~~~~~~~~~~~
       >           1 error generated.
```
