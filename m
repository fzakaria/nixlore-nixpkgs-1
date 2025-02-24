From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nondeterministic ordering in Python 'dist-info/RECORD' files
Date: Mon, 24 Feb 2025 09:05:18 +0000
Message-ID: <384708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384708
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few packages that are unreproducible because the file ordering in 'dist-info/RECORD' files does not appear to be deterministic. This issue is intended to be a 'parent issue' for those.

This issue has been mentioned in the cpython bugtracker (https://github.com/python/cpython/issues/73603) and mentions the root of the issue is likely in build tools such as wheel and setuptools. I haven't checked yet which tool is generating those files in our cases, nor found a corresponding entry in their bugtrackers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/384708
