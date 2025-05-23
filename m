From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: cs50 (python package)
Date: Fri, 23 May 2025 18:10:44 +0000
Message-ID: <410233.c2905392307@nixpkgs.nixlore.dev>
In-Reply-To: <410233@nixpkgs.nixlore.dev>
References: <410233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410233#issuecomment-2905392307
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, it works in python code;  but not in the nix package with `pythonImportsCheck = [ "cs50.get_int" ];`.  though i dont know if that even matters or not.

----
update after reading the input below: [noting on 2025-05-27]

* oh, it performs verbatim `import <member of pythonImportsCheck>`.  i thought `cs50.get_int` would somehow get translated to `from cs50 import get_int`.
* link to the licences file to specify the correct name: https://github.com/NixOS/nixpkgs/blob/01a4aa202cdd1c92d1428cd0f8843a53bfe07bd9/lib/licenses.nix#L669-L682
