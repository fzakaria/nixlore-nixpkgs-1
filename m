From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nondeterministic ordering in Python 'dist-info/RECORD' files
Date: Sun, 06 Apr 2025 08:59:07 +0000
Message-ID: <384708.c2781317129@nixpkgs.nixlore.dev>
In-Reply-To: <384708@nixpkgs.nixlore.dev>
References: <384708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384708#issuecomment-2781317129
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @raboof, @gepbird — I'm currently looking into this, and I think the culprit might be this line: [wheelfile.py#L235](https://github.com/pypa/wheel/blob/1da658384bbfc14c091085bb98828e68368a1ed5/src/wheel/wheelfile.py#L235), possibly due to dictionary iteration. More updates later — my laptop's about to die.
