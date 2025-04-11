From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.matplotlib: remove unused dependencies
Date: Fri, 11 Apr 2025 19:10:20 +0000
Message-ID: <397240.c2797819800@nixpkgs.nixlore.dev>
In-Reply-To: <397240@nixpkgs.nixlore.dev>
References: <397240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397240#issuecomment-2797819800
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested
```python
import matplotlib as mpl
mpl.use('tkagg')
import matplotlib.pyplot as plt
plt.plot([1,2,3])
plt.show()
```
Doesn't produce error messages (at least, inside xvfb-run).
