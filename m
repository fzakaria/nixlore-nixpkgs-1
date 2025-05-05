From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Mon, 05 May 2025 18:37:44 +0000
Message-ID: <397658.c2851976848@nixpkgs.nixlore.dev>
In-Reply-To: <397658@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#issuecomment-2851976848
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Platform support is wider for the reference FMUs if I interpret https://github.com/modelica/Reference-FMUs/blob/main/CMakeLists.txt#L23 and https://github.com/modelica/Reference-FMUs/blob/main/CMakeLists.txt?plain=1#L54-L60 correctly.

Should aarch64-darwin just be marked `broken` then?
