From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladspa-sdk: fix test when /tmp is not writable
Date: Fri, 08 Dec 2023 12:33:08 +0000
Message-ID: <272775.c1847093640@nixpkgs.nixlore.dev>
In-Reply-To: <272775@nixpkgs.nixlore.dev>
References: <272775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272775#issuecomment-1847093640
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @pbsds 

I see there's a qt build error

```
PythonQtClassWrapper.h:52:10: fatal error: eval.h: No such file or directory
   52 | #include "eval.h"
      |          ^~~~~~~~
compilation terminated.
In file included from PythonQtInstanceWrapper.h:48,
                 from PythonQt.h:48,
                 from PythonQt.cpp:42:
PythonQtClassWrapper.h:52:10: fatal error: eval.h: No such file or directory
   52 | #include "eval.h"
      |          ^~~~~~~~
```

It's defenitely unrelated issue
