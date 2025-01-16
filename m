From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: pin boost183 and allow implicit-function-declaration to fix build
Date: Thu, 16 Jan 2025 19:46:05 +0000
Message-ID: <373889.c2596749368@nixpkgs.nixlore.dev>
In-Reply-To: <373889@nixpkgs.nixlore.dev>
References: <373889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373889#issuecomment-2596749368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats the error with boost 1.86

```
0ad> OverlayRenderer.cpp
0ad> ParticleRenderer.cpp
0ad> PatchRData.cpp
0ad> PostprocManager.cpp
0ad> RenderModifiers.cpp
0ad> Renderer.cpp
0ad> ../../../source/graphics/TextureManager.cpp: In member function 'CTextureConverter::Settings CTextureManagerImpl::GetConverterSettings(const CTexturePtr&)':
0ad> ../../../source/graphics/TextureManager.cpp:788:87: error: 'boost::filesystem::wpath' {aka 'class boost::filesystem::path'} has no member named 'leaf'
0ad>   788 |                 return m_TextureConverter.ComputeSettings(GetWstringFromWpath(srcPath.leaf()), files);
0ad>       |                                                                                       ^~~~
0ad> RenderingOptions.cpp
0ad> Scene.cpp
0ad> SceneRenderer.cpp
0ad> ShadowMap.cpp
0ad> SilhouetteRenderer.cpp
0ad> SkyManager.cpp
0ad> TerrainOverlay.cpp
0ad> TerrainRenderer.cpp
0ad> TexturedLineRData.cpp
```
