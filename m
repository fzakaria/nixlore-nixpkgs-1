From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 16.1.53 -> 16.1.63
Date: Mon, 04 Mar 2024 11:54:30 +0000
Message-ID: <293065.c1976412975@nixpkgs.nixlore.dev>
In-Reply-To: <293065@nixpkgs.nixlore.dev>
References: <293065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293065#issuecomment-1976412975
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sage tests fail with `Jmol failed to create file /build/tmpu9e8c2ue/dir_m_a57sgl/preview.png: vwr handling error condition: java.lang.NoSuchMethodError: 'boolean org.jmol.render.TextRenderer.render(org.jmol.viewer.TransformManager, org.jmol.modelset.Text, org.jmol.api.JmolRendererInterface, float, float, float[], float[], javajs.util.P3i, short, int, int)'`.
