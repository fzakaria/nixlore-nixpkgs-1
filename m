From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] selinux: package bumps
Date: Tue, 11 Feb 2025 20:13:13 +0000
Message-ID: <381014.c2651967128@nixpkgs.nixlore.dev>
In-Reply-To: <381014@nixpkgs.nixlore.dev>
References: <381014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381014#issuecomment-2651967128
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
44f7af068d53085eb1066454419ba7bc0e9b6cfd is the first bad commit
commit 44f7af068d53085eb1066454419ba7bc0e9b6cfd (HEAD)
Author: Christian Göttsche <cgzones@googlemail.com>
Date:   Tue Nov 5 19:33:12 2024 +0100
    libselinux/utils: introduce selabel_compare
    
    Add a utility around selabel_cmp(3).
    
    Can be used by users to compare a pre-compiled fcontext file to an
    original text-based file context definition file.
    
    Can be used for development to verify compilation and parsing of the
    pre-compiled fcontext format works correctly.
    
    Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
    Acked-by: James Carter <jwcart2@gmail.com>
 libselinux/utils/.gitignore        |   1 +
 libselinux/utils/selabel_compare.c | 122 +++++++++++++++++++++++++++++++++++++
 2 files changed, 123 insertions(+)
 create mode 100644 libselinux/utils/selabel_compare.c
```
Trying to figure out why…
