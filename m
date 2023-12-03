From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Sun, 03 Dec 2023 13:04:57 +0000
Message-ID: <267311.c1837474996@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-1837474996
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `pytq5` now builds "with everything" and the package is simpler.
- `qwebengine` now builds and uses more system libraries, but for some reason there's no `qwebengine_convert_dict`. And something still insists on building the bundled ICU. (Maybe these things are connected.)
- `pyqtwebengine` builds and the package is a bit simpler.
- `qutebrowser` builds and runs ;)
- `qtbase` + `cmake` combination now should "just work".
