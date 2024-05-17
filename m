From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgbrd-grabber: 7.10.0 -> 7.12.2
Date: Fri, 17 May 2024 14:04:00 +0000
Message-ID: <312447.c2117683617@nixpkgs.nixlore.dev>
In-Reply-To: <312447@nixpkgs.nixlore.dev>
References: <312447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312447#issuecomment-2117683617
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix build .#imgbrd-grabber
> tree result/
 result
├──  bin
│  ├──  .Grabber-cli-wrapped -> ../share/Grabber/Grabber-cli
│  ├──  .Grabber-wrapped -> ../share/Grabber/Grabber
│  ├──  Grabber
│  └──  Grabber-cli
├──  include
│  └──  lexbor
│     ├──  core
│     │  ├──  array.h
│     │  ├──  array_obj.h
│     │  ├──  avl.h
│     │  ├──  base.h
│     │  ├──  bst.h
│     │  ├──  bst_map.h
│     │  ├──  conv.h
│     │  ├──  core.h
│     │  ├──  def.h
│     │  ├──  diyfp.h
│     │  ├──  dobject.h
│     │  ├──  dtoa.h
│     │  ├──  fs.h
│     │  ├──  hash.h
│     │  ├──  in.h
│     │  ├──  lexbor.h
│     │  ├──  mem.h
│     │  ├──  mraw.h
│     │  ├──  perf.h
│     │  ├──  plog.h
│     │  ├──  print.h
│     │  ├──  sbst.h
│     │  ├──  serialize.h
│     │  ├──  shs.h
│     │  ├──  str.h
│     │  ├──  str_res.h
│     │  ├──  strtod.h
│     │  ├──  types.h
│     │  └──  utils.h
│     ├──  css
│     │  ├──  selectors
│     │  │  ├──  base.h
│     │  │  ├──  pseudo.h
│     │  │  ├──  pseudo_const.h
│     │  │  ├──  pseudo_res.h
│     │  │  ├──  pseudo_state.h
│     │  │  ├──  selector.h
│     │  │  ├──  selectors.h
│     │  │  └──  state.h
│     │  ├──  syntax
│     │  │  ├──  tokenizer
│     │  │  │  └──  error.h
│     │  │  ├──  anb.h
│     │  │  ├──  base.h
│     │  │  ├──  parser.h
│     │  │  ├──  res.h
│     │  │  ├──  state.h
│     │  │  ├──  state_res.h
│     │  │  ├──  token.h
│     │  │  ├──  token_res.h
│     │  │  └──  tokenizer.h
│     │  ├──  base.h
│     │  ├──  css.h
│     │  ├──  log.h
│     │  ├──  node.h
│     │  ├──  parser.h
│     │  └──  stylesheet.h
│     ├──  dom
│     │  ├──  interfaces
│     │  │  ├──  attr.h
│     │  │  ├──  attr_const.h
│     │  │  ├──  attr_res.h
│     │  │  ├──  cdata_section.h
│     │  │  ├──  character_data.h
│     │  │  ├──  comment.h
│     │  │  ├──  document.h
│     │  │  ├──  document_fragment.h
│     │  │  ├──  document_type.h
│     │  │  ├──  element.h
│     │  │  ├──  event_target.h
│     │  │  ├──  node.h
│     │  │  ├──  processing_instruction.h
│     │  │  ├──  shadow_root.h
│     │  │  └──  text.h
│     │  ├──  base.h
│     │  ├──  collection.h
│     │  ├──  dom.h
│     │  ├──  exception.h
│     │  └──  interface.h
│     ├──  encoding
│     │  ├──  base.h
│     │  ├──  const.h
│     │  ├──  decode.h
│     │  ├──  encode.h
│     │  ├──  encoding.h
│     │  ├──  multi.h
│     │  ├──  range.h
│     │  ├──  res.h
│     │  └──  single.h
│     ├──  html
│     │  ├──  interfaces
│     │  │  ├──  anchor_element.h
│     │  │  ├──  area_element.h
│     │  │  ├──  audio_element.h
│     │  │  ├──  base_element.h
│     │  │  ├──  body_element.h
│     │  │  ├──  br_element.h
│     │  │  ├──  button_element.h
│     │  │  ├──  canvas_element.h
│     │  │  ├──  d_list_element.h
│     │  │  ├──  data_element.h
│     │  │  ├──  data_list_element.h
│     │  │  ├──  details_element.h
│     │  │  ├──  dialog_element.h
│     │  │  ├──  directory_element.h
│     │  │  ├──  div_element.h
│     │  │  ├──  document.h
│     │  │  ├──  element.h
│     │  │  ├──  embed_element.h
│     │  │  ├──  field_set_element.h
│     │  │  ├──  font_element.h
│     │  │  ├──  form_element.h
│     │  │  ├──  frame_element.h
│     │  │  ├──  frame_set_element.h
│     │  │  ├──  head_element.h
│     │  │  ├──  heading_element.h
│     │  │  ├──  hr_element.h
│     │  │  ├──  html_element.h
│     │  │  ├──  iframe_element.h
│     │  │  ├──  image_element.h
│     │  │  ├──  input_element.h
│     │  │  ├──  label_element.h
│     │  │  ├──  legend_element.h
│     │  │  ├──  li_element.h
│     │  │  ├──  link_element.h
│     │  │  ├──  map_element.h
│     │  │  ├──  marquee_element.h
│     │  │  ├──  media_element.h
│     │  │  ├──  menu_element.h
│     │  │  ├──  meta_element.h
│     │  │  ├──  meter_element.h
│     │  │  ├──  mod_element.h
│     │  │  ├──  o_list_element.h
│     │  │  ├──  object_element.h
│     │  │  ├──  opt_group_element.h
│     │  │  ├──  option_element.h
│     │  │  ├──  output_element.h
│     │  │  ├──  paragraph_element.h
│     │  │  ├──  param_element.h
│     │  │  ├──  picture_element.h
│     │  │  ├──  pre_element.h
│     │  │  ├──  progress_element.h
│     │  │  ├──  quote_element.h
│     │  │  ├──  script_element.h
│     │  │  ├──  select_element.h
│     │  │  ├──  slot_element.h
│     │  │  ├──  source_element.h
│     │  │  ├──  span_element.h
│     │  │  ├──  style_element.h
│     │  │  ├──  table_caption_element.h
│     │  │  ├──  table_cell_element.h
│     │  │  ├──  table_col_element.h
│     │  │  ├──  table_element.h
│     │  │  ├──  table_row_element.h
│     │  │  ├──  table_section_element.h
│     │  │  ├──  template_element.h
│     │  │  ├──  text_area_element.h
│     │  │  ├──  time_element.h
│     │  │  ├──  title_element.h
│     │  │  ├──  track_element.h
│     │  │  ├──  u_list_element.h
│     │  │  ├──  unknown_element.h
│     │  │  ├──  video_element.h
│     │  │  └──  window.h
│     │  ├──  tokenizer
│     │  │  ├──  error.h
│     │  │  ├──  res.h
│     │  │  ├──  state.h
│     │  │  ├──  state_comment.h
│     │  │  ├──  state_doctype.h
│     │  │  ├──  state_rawtext.h
│     │  │  ├──  state_rcdata.h
│     │  │  └──  state_script.h
│     │  ├──  tree
│     │  │  ├──  insertion_mode
│     │  │  ├──  active_formatting.h
│     │  │  ├──  error.h
│     │  │  ├──  insertion_mode.h
│     │  │  ├──  open_elements.h
│     │  │  └──  template_insertion.h
│     │  ├──  base.h
│     │  ├──  encoding.h
│     │  ├──  html.h
│     │  ├──  interface.h
│     │  ├──  interface_res.h
│     │  ├──  node.h
│     │  ├──  parser.h
│     │  ├──  serialize.h
│     │  ├──  tag.h
│     │  ├──  tag_res.h
│     │  ├──  token.h
│     │  ├──  token_attr.h
│     │  ├──  tokenizer.h
│     │  ├──  tree.h
│     │  └──  tree_res.h
│     ├──  ns
│     │  ├──  base.h
│     │  ├──  const.h
│     │  ├──  ns.h
│     │  └──  res.h
│     ├──  selectors
│     │  ├──  base.h
│     │  └──  selectors.h
│     ├──  tag
│     │  ├──  base.h
│     │  ├──  const.h
│     │  ├──  res.h
│     │  └──  tag.h
│     └──  utils
│        ├──  base.h
│        ├──  http.h
│        ├──  utils.h
│        └──  warc.h
├──  lib
│  ├──  liblexbor.so -> liblexbor.so.2
│  ├──  liblexbor.so.2 -> liblexbor.so.2.1.0
│  ├──  liblexbor.so.2.1.0
│  └──  liblexbor_static.a
└──  share
   ├──  applications
   │  └──  org.bionus.Grabber.desktop
   ├──  Grabber
   │  ├──  crashreporter
   │  │  ├──  ChineseSimplified.qm
   │  │  ├──  English.qm
   │  │  ├──  French.qm
   │  │  ├──  German.qm
   │  │  ├──  Indonesian.qm
   │  │  ├──  Italian.qm
   │  │  ├──  Japanese.qm
   │  │  ├──  Korean.qm
   │  │  ├──  Polish.qm
   │  │  ├──  Portuguese.qm
   │  │  ├──  PortugueseBrazilian.qm
   │  │  ├──  Russian.qm
   │  │  ├──  Spanish.qm
   │  │  └──  Vietnamese.qm
   │  ├──  languages
   │  │  ├──  ChineseSimplified.qm
   │  │  ├──  English.qm
   │  │  ├──  French.qm
   │  │  ├──  German.qm
   │  │  ├──  Indonesian.qm
   │  │  ├──  Italian.qm
   │  │  ├──  Japanese.qm
   │  │  ├──  Korean.qm
   │  │  ├──  languages.ini
   │  │  ├──  Polish.qm
   │  │  ├──  Portuguese.qm
   │  │  ├──  PortugueseBrazilian.qm
   │  │  ├──  Russian.qm
   │  │  ├──  Spanish.qm
   │  │  └──  Vietnamese.qm
   │  ├──  sites
   │  │  ├──  'Anime pictures'
   │  │  │  ├──  anime-pictures.net
   │  │  │  │  ├──  defaults.ini
   │  │  │  │  └──  tag-types.txt
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  ArtStation
   │  │  │  ├──  www.artstation.com
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  Booru.io
   │  │  │  ├──  booru.io
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  Danbooru
   │  │  │  ├──  behoimi.org
   │  │  │  │  ├──  defaults.ini
   │  │  │  │  └──  tag-types.txt
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  'Danbooru (2.0)'
   │  │  │  ├──  danbooru.donmai.us
   │  │  │  │  ├──  defaults.ini
   │  │  │  │  └──  tag-types.txt
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  DeviantArt
   │  │  │  ├──  www.deviantart.com
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  E-Hentai
   │  │  │  ├──  e-hentai.org
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  exhentai.org
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  E-Shuushuu
   │  │  │  ├──  e-shuushuu.net
   │  │  │  │  ├──  defaults.ini
   │  │  │  │  └──  tag-types.txt
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  E621
   │  │  │  ├──  e621.net
   │  │  │  │  ├──  defaults.ini
   │  │  │  │  └──  tag-types.txt
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  FurAffinity
   │  │  │  ├──  www.furaffinity.net
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  'Gelbooru (0.1)'
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  'Gelbooru (0.2)'
   │  │  │  ├──  gelbooru.com
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  Gfycat
   │  │  │  └──  downloader.js
   │  │  ├──  'Hentai Cosplays'
   │  │  │  ├──  hentai-cosplays.com
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  Kemono
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  Mastodon
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  Moebooru
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  'Newgrounds Art'
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  NHentai
   │  │  │  ├──  nhentai.net
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  Nijie
   │  │  │  ├──  nijie.info
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  Philomena
   │  │  │  ├──  derpibooru.org
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  Pixiv
   │  │  │  ├──  www.pixiv.net
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  Reddit
   │  │  │  ├──  www.reddit.com
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  'Rule34.us Gelbooru'
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  └──  sites.txt
   │  │  ├──  Shimmie
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  Slushe
   │  │  │  ├──  slushe.com
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  Szurubooru
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  └──  sites.txt
   │  │  ├──  Twitter
   │  │  │  ├──  api.twitter.com
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  WallHaven
   │  │  │  ├──  wallhaven.cc
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  Zerochan
   │  │  │  ├──  www.zerochan.net
   │  │  │  │  └──  defaults.ini
   │  │  │  ├──  icon.png
   │  │  │  ├──  model.js
   │  │  │  ├──  sites.txt
   │  │  │  └──  supported.txt
   │  │  ├──  exclude.txt
   │  │  ├──  exclude_xcopy.txt
   │  │  └──  helper.js
   │  ├──  themes
   │  │  ├──  Default
   │  │  │  └──  style.css
   │  │  └──  QDarkStyleSheet
   │  │     ├──  img
   │  │     │  ├──  branch_closed-on.png
   │  │     │  ├──  branch_closed.png
   │  │     │  ├──  branch_open-on.png
   │  │     │  ├──  branch_open.png
   │  │     │  ├──  checkbox_checked.png
   │  │     │  ├──  checkbox_checked_disabled.png
   │  │     │  ├──  checkbox_checked_focus.png
   │  │     │  ├──  checkbox_indeterminate.png
   │  │     │  ├──  checkbox_indeterminate_disabled.png
   │  │     │  ├──  checkbox_indeterminate_focus.png
   │  │     │  ├──  checkbox_unchecked.png
   │  │     │  ├──  checkbox_unchecked_disabled.png
   │  │     │  ├──  checkbox_unchecked_focus.png
   │  │     │  ├──  close-hover.png
   │  │     │  ├──  close-pressed.png
   │  │     │  ├──  close.png
   │  │     │  ├──  down_arrow.png
   │  │     │  ├──  down_arrow_disabled.png
   │  │     │  ├──  Hmovetoolbar.png
   │  │     │  ├──  Hsepartoolbar.png
   │  │     │  ├──  left_arrow.png
   │  │     │  ├──  left_arrow_disabled.png
   │  │     │  ├──  radio_checked.png
   │  │     │  ├──  radio_checked_disabled.png
   │  │     │  ├──  radio_checked_focus.png
   │  │     │  ├──  radio_unchecked.png
   │  │     │  ├──  radio_unchecked_disabled.png
   │  │     │  ├──  radio_unchecked_focus.png
   │  │     │  ├──  right_arrow.png
   │  │     │  ├──  right_arrow_disabled.png
   │  │     │  ├──  sizegrip.png
   │  │     │  ├──  stylesheet-branch-end.png
   │  │     │  ├──  stylesheet-branch-more.png
   │  │     │  ├──  stylesheet-vline.png
   │  │     │  ├──  transparent.png
   │  │     │  ├──  undock.png
   │  │     │  ├──  up_arrow.png
   │  │     │  ├──  up_arrow_disabled.png
   │  │     │  ├──  Vmovetoolbar.png
   │  │     │  └──  Vsepartoolbar.png
   │  │     └──  style.css
   │  ├──  webservices
   │  │  ├──  1.ico
   │  │  ├──  2.ico
   │  │  ├──  3.ico
   │  │  ├──  4.ico
   │  │  ├──  5.ico
   │  │  └──  6.ico
   │  ├──  Grabber
   │  ├──  Grabber-cli
   │  ├──  settings.ini
   │  └──  words.txt
   ├──  icons
   │  └──  hicolor
   │     ├──  48x48
   │     │  └──  apps
   │     │     └──  grabber.png
   │     ├──  96x96
   │     │  └──  apps
   │     │     └──  grabber.png
   │     └──  128x128
   │        └──  apps
   │           └──  grabber.png
   └──  metainfo
      └── 󰗀 org.bionus.Grabber.metainfo.xml
```
