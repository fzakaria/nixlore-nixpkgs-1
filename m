From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Thu, 28 Mar 2024 07:50:55 +0000
Message-ID: <298048.c2024604242@nixpkgs.nixlore.dev>
In-Reply-To: <298048@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#issuecomment-2024604242
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I saw that other packages have an `enableParallelBuilding = true;` assignment; perhaps it makes sense to add that here as well?

Good catch! I thought it is the default but apparently, it is not.
